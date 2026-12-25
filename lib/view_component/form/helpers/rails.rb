# frozen_string_literal: true

module ViewComponent
  module Form
    module Helpers
      # rubocop:disable-next Metrics/ModuleLength
      module Rails
        # rubocop:disable-next Metrics/MethodLength
        def self.included(base)
          base.class_eval do # rubocop:disable Metrics/BlockLength
            (field_helpers - %i[
              text_area
              textarea
              check_box
              checkbox
              datetime_field
              datetime_local_field
              fields
              fields_for
              file_field
              hidden_field
              label
              phone_field
              radio_button
            ]).each do |selector|
              class_eval <<-RUBY_EVAL, __FILE__, __LINE__ + 1
                def #{selector}(method, options = {}) # def text_field(method, options = {})
                  render_component(                   #   render_component(
                    :#{selector},                     #     :text_field,
                    @object_name,                     #     @object_name,
                    method,                           #     method,
                    objectify_options(options),       #     objectify_options(options),
                  )                                   #   )
                end                                   # end
              RUBY_EVAL
            end

            alias_method :phone_field, :telephone_field
          end
        end

        def text_area(method, options = {})
          render_component(:text_area, @object_name, method, objectify_options(options))
        end

        # See: https://github.com/rails/rails/blob/33d60cb02dcac26d037332410eabaeeb0bdc384c/actionview/lib/action_view/helpers/form_helper.rb#L2280
        def label(method, text = nil, options = {}, &)
          render_component(:label, @object_name, method, text, objectify_options(options), &)
        end

        def datetime_field(method, options = {})
          render_component(
            :datetime_local_field, @object_name, method, objectify_options(options)
          )
        end
        alias datetime_local_field datetime_field

        def check_box(method, options = {}, checked_value = "1", unchecked_value = "0")
          render_component(:check_box, @object_name, method, checked_value, unchecked_value, objectify_options(options))
        end

        def radio_button(method, tag_value, options = {})
          render_component(
            :radio_button, @object_name, method, tag_value, objectify_options(options)
          )
        end

        def file_field(method, options = {})
          self.multipart = true
          render_component(:file_field, @object_name, method, objectify_options(options))
        end

        def submit(value = nil, options = {})
          if value.is_a?(Hash)
            options = value
            value = nil
          end
          value ||= submit_default_value
          render_component(:submit, value, options)
        end

        # Like Rails, a Symbol names the button after an attribute
        def button(value = nil, options = {}, &)
          case value
          when Hash
            options = value
            value = nil
          when Symbol
            options = { name: field_name(value), id: field_id(value) }.merge(options)
            value = nil
          end

          render_component(:button, value || submit_default_value, formmethod_options(options), &)
        end

        # See: https://github.com/rails/rails/blob/fe76a95b0d252a2d7c25e69498b720c96b243ea2/actionview/lib/action_view/helpers/form_options_helper.rb
        def select(method, choices = nil, options = {}, html_options = {}, &)
          render_component(
            :select, @object_name, method, choices, objectify_options(options),
            @default_html_options.merge(html_options), &
          )
        end

        # rubocop:disable Metrics/ParameterLists
        def collection_select(method, collection, value_method, text_method, options = {}, html_options = {})
          render_component(
            :collection_select, @object_name, method, collection, value_method, text_method,
            objectify_options(options), @default_html_options.merge(html_options)
          )
        end

        def grouped_collection_select(
          method, collection,
          group_method, group_label_method, option_key_method, option_value_method,
          options = {}, html_options = {}
        )
          render_component(
            :grouped_collection_select, @object_name, method, collection, group_method,
            group_label_method, option_key_method, option_value_method,
            objectify_options(options), @default_html_options.merge(html_options)
          )
        end

        # Like Rails, the block is called for each item with its builder (see ElementProc)
        def collection_check_boxes(method, collection, value_method, text_method, options = {}, html_options = {},
                                   &block)
          options = options.merge(element_proc: block) if block

          render_component(
            :collection_check_boxes, @object_name, method, collection, value_method, text_method,
            objectify_options(options), @default_html_options.merge(html_options)
          )
        end

        def collection_radio_buttons(
          method, collection,
          value_method, text_method,
          options = {}, html_options = {},
          &block
        )
          options = options.merge(element_proc: block) if block

          render_component(
            :collection_radio_buttons, @object_name, method, collection, value_method, text_method,
            objectify_options(options), @default_html_options.merge(html_options)
          )
        end
        # rubocop:enable Metrics/ParameterLists

        # Unlike the other selects, Rails' date and time selects don't take the builder's default HTML options (its
        # index and namespace), which would be rendered as attributes
        def date_select(method, options = {}, html_options = {})
          render_component(:date_select, @object_name, method, objectify_options(options), html_options)
        end

        def datetime_select(method, options = {}, html_options = {})
          render_component(:datetime_select, @object_name, method, objectify_options(options), html_options)
        end

        def time_select(method, options = {}, html_options = {})
          render_component(:time_select, @object_name, method, objectify_options(options), html_options)
        end

        def time_zone_select(method, priority_zones = nil, options = {}, html_options = {})
          render_component(
            :time_zone_select, @object_name, method, priority_zones,
            objectify_options(options), @default_html_options.merge(html_options)
          )
        end

        def weekday_select(method, options = {}, html_options = {})
          render_component(
            :weekday_select, @object_name, method,
            objectify_options(options), @default_html_options.merge(html_options)
          )
        end

        if defined?(ActionView::Helpers::Tags::ActionText)
          def rich_text_area(method, options = {}, &)
            render_component(:rich_text_area, @object_name, method, objectify_options(options), &)
          end
        end

        private

        # Like Rails, a formmethod other than get or post is sent as the `_method` param
        def formmethod_options(options)
          formmethod = options[:formmethod]
          return options if formmethod.blank? || /post|get/i.match?(formmethod)
          return options if options.key?(:name) || options.key?(:value)

          options.merge(formmethod: :post, name: "_method", value: formmethod)
        end
      end
    end
  end
end
