
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |hud-nav
  :entries $ {} $ :default
    {} (:init-fn 'hud-nav.main/main!) (:mode :js) (:reload-fn 'hud-nav.main/reload!) (:target :browser)
      :modules $ [] |respo.calcit/ |respo-ui.calcit/
      :type-slots $ {} $ :dispatch-op 'hud-nav.schema/Op
  :files $ {}
    'hud-nav.comp $ %{} 'FileEntry
      :defs $ {}
        'comp-hud-nav $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-hud-nav (tab tabs)
            div
              {} $ :class-name style-nav
              keyed-> ({})
                map tabs $ fn (item)
                  let
                      id $ :id item
                    keyed-element (to-string id)
                      div
                        {}
                          :class-name $ str-spaced style-tab css/font-fancy!
                          :on-click $ fn (_event dispatch!)
                            fn-type $ Fn respo.schema/RespoEvent
                              Fn Op $ -> Unit
                              -> Unit
                            dispatch! $ Op :tab id
                          :style $ if (= tab id)
                            Some $ {} $ :color :white
                            , None
                        <> $ :label item
          :schema $ quote $ Fn Tag (List TabItem) (-> respo.schema/Component)
        'style-nav $ %{} 'CodeEntry
          :code $ quote $ defstyle style-nav
            {} $ |& $ {} (:position :absolute) (:top 12)
          :schema $ quote String
        'style-tab $ %{} 'CodeEntry
          :code $ quote $ defstyle style-tab
            {}
              |& $ {} (:line-height |1.4) (:margin-top 2) (:padding "|0 8px") (:width :fit-content)
                :color $ hsl 0 0 100 0.5
                :cursor :pointer
                :transition-duration |200ms
                :border-radius |4px
                :background-color $ hsl 0 0 0 0.2
              |&:hover $ {}
                :background-color $ hsl 0 0 0 0.5
                :color :white
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns hud-nav.comp $ :require (respo-ui.css :as css)
          respo.css :refer $ defstyle
          respo.util.format :refer $ hsl
          respo.core :refer $ defcomp <> div keyed-> keyed-element
          hud-nav.schema :refer $ Op TabItem
    'hud-nav.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (store)
            let
                tab $ :tab store
              div
                {} $ :class-name $ str-spaced css/global css/row
                comp-hud-nav tab schema/tabs
          :schema $ quote $ Fn Store (-> respo.schema/Component)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns hud-nav.comp.container $ :require (respo-ui.css :as css)
          respo.core :refer $ defcomp div
          hud-nav.config :refer $ dev?
          hud-nav.schema :as schema
          hud-nav.schema :refer $ Store
          hud-nav.comp :refer $ comp-hud-nav
    'hud-nav.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} $ :storage-key |workflow
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns hud-nav.config
    'hud-nav.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store schema/store
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            reset! *store $ updater @*store op
            render-app!
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (render-app!) (println "|App started.") &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (render-app!)
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with!
              .unwrap $ dom/query-selector |.app
              fn () $ comp-container @*store
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns hud-nav.main $ :require
          respo.core :refer $ render-with!
          hud-nav.comp.container :refer $ comp-container
          hud-nav.updater :refer $ updater
          hud-nav.schema :as schema
          respo.ffi.browser :as dom
    'hud-nav.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op (:tab Tag) (:hydrate-storage hud-nav.schema/Store)
          :schema $ quote EnumDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store (:tab Tag)
          :schema $ quote StructDef
        'TabItem $ %{} 'CodeEntry
          :code $ quote $ defstruct TabItem (:id Tag) (:label String)
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry
          :code $ quote $ def store (Store :tab :a)
          :schema $ quote Store
        'tabs $ %{} 'CodeEntry
          :code $ quote $ def tabs
            [] (TabItem :id :a :label |A) (TabItem :id :b :label |B) (TabItem :id :c :label |C)
          :schema $ quote $ List TabItem
      :ns $ %{} 'NsEntry $ :code
        quote $ ns hud-nav.schema
    'hud-nav.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op)
            match op
              (:tab t) (assoc store :tab t)
              (:hydrate-storage data) data
              _ store
          :schema $ quote $ Fn hud-nav.schema/Store hud-nav.schema/Op (-> hud-nav.schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |operation-boundary)
            :code $ quote $ let
                original $ hud-nav.schema/Store :tab :a
                restored $ hud-nav.schema/Store :tab :c
                invalid-op $ format-cirru-edn $ :: :tab |wrong
              assert= (hud-nav.schema/Store :tab :b)
                updater original $ parse-cirru-edn-as
                  format-cirru-edn $ hud-nav.schema/Op :tab :b
                  , 'hud-nav.schema/Op
              assert= restored $ updater original $ parse-cirru-edn-as
                format-cirru-edn $ hud-nav.schema/Op :hydrate-storage restored
                , 'hud-nav.schema/Op
              assert= :rejected $ try
                do (parse-cirru-edn-as invalid-op 'hud-nav.schema/Op) :accepted
                fn (message) :rejected
      :ns $ %{} 'NsEntry $ :code
        quote $ ns hud-nav.updater
