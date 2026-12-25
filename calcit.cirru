
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states store.:states
                cursor $ decode-map-as
                  .unwrap-or (get states :cursor) ([])
                  List respo.schema/CoordKey
                state $ decode-map-as
                  .unwrap-or (get states :data)
                    {} $ :inputs $ []
                  , app.schema/InputState
                inputs $ :inputs state
              div
                {} $ :style $ .merge ui/global ui/fullscreen ui/column
                div
                  {} $ :style $ .merge ui/expand
                    {} (:padding |40px) (:font-size |32px)
                  <> $ -> inputs (map markup-tone) (join-string "| ")
                div
                  {} $ :style $ .merge ui/expand
                    {} (:padding |16px) (:font-size |32px)
                  input $ {} (:value |) (:style ui/input) (:placeholder |TODO)
                div
                  {} $ :style $ .merge ui/row-center
                    {} $ :padding |16px
                  let
                      keyboard-states $ >> states :keyboard
                      keyboard-cursor $ state-cursor keyboard-states
                      keyboard-state $ pick-state keyboard-states app.schema/KeyboardState $ app.schema/KeyboardState :buffer ([])
                    comp-keyboard keyboard-cursor keyboard-state $ fn (input-action)
                      match input-action
                        (:append chunk)
                          Op :edit-state cursor $ app.schema/InputState :inputs $ conj inputs (join-string chunk |)
                        (:backspace)
                          Op :edit-state cursor $ app.schema/InputState :inputs $ butlast inputs
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control!
                  , None
          :schema $ quote $ Fn (reel.typed/State Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-keyboard $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-keyboard (cursor state on-input)
            let
                buffer $ :buffer state
                keyboard $ match (.len buffer) (0 initial-keyboard) (1 vowel-keyboard) (2 tone-keyboard)
                  _ $ []
              div
                {} $ :style $ .merge ui/center
                  {} $ :font-family "|Yomogi, cursive"
                div
                  {} $ :style $ {} (:font-size |40px)
                  <> $ join-string buffer |
                div
                  {} $ :style ui/row-center
                  respo.core/keyed-> ({})
                    -> keyboard $ map-indexed $ fn (idx row)
                      respo.core/keyed-element idx $ respo.core/keyed->
                        {} $ :style ui/row
                        -> row $ map-indexed $ fn (j key)
                          respo.core/keyed-element j $ div
                            {} (:class-name |keystroke) (:style style-keystroke)
                              :on-click $ fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn Op (-> Unit) (:features :io :state)
                                  -> Unit
                                  :features :io :state
                                when (not= key |.)
                                  let
                                      chunk $ conj buffer key
                                    if
                                      >= (.len chunk) 3
                                      do
                                        d! $ on-input $ KeyboardInput :append chunk
                                        d! $ Op :edit-state cursor $ app.schema/KeyboardState :buffer ([])
                                      d! $ Op :edit-state cursor $ app.schema/KeyboardState :buffer chunk
                            <> key
                  respo.core/keyed-> ({})
                    -> ([] "|⌫" |. |. "|⚁")
                      map-indexed $ fn (idx key)
                        respo.core/keyed-element idx $ div
                          {} (:style style-keystroke)
                            :on-click $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn Op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :state :js-ffi
                              match key
                                "|⌫" $ if (empty? buffer)
                                  d! $ on-input $ KeyboardInput :backspace
                                  d! $ Op :edit-state cursor $ app.schema/KeyboardState :buffer (butlast buffer)
                                "|⚁" $ request-fullscreen!
                                _ $ println |TODO
                          <> key
          :schema $ quote $ Fn (List respo.schema/CoordKey) app.schema/KeyboardState
            Fn KeyboardInput $ -> Op
            -> respo.schema/Component
            :features :io
        'mark-vowel $ %{} 'CodeEntry
          :code $ quote $ defn mark-vowel (vowel tone)
            let
                x $ [] vowel tone
              println |vvvv x
              cond
                  = x $ [] |a "|→"
                  , "|ā"
                (= x ([] |a "|↗"))
                  , "|á"
                (= x ([] |a "|↺"))
                  , "|ǎ"
                (= x ([] |a "|↘"))
                  , "|à"
                (= x ([] |e "|→"))
                  , "|ē"
                (= x ([] |e "|↗"))
                  , "|é"
                (= x ([] |e "|↺"))
                  , "|ě"
                (= x ([] |e "|↘"))
                  , "|è"
                (= x ([] |i "|→"))
                  , "|ī"
                (= x ([] |i "|↗"))
                  , "|í"
                (= x ([] |i "|↺"))
                  , "|ǐ"
                (= x ([] |i "|↘"))
                  , "|ì"
                (= x ([] |o "|→"))
                  , "|ō"
                (= x ([] |o "|↗"))
                  , "|ó"
                (= x ([] |o "|↺"))
                  , "|ǒ"
                (= x ([] |o "|↘"))
                  , "|ò"
                (= x ([] |u "|→"))
                  , "|ū"
                (= x ([] |u "|↗"))
                  , "|ú"
                (= x ([] |u "|↺"))
                  , "|ǔ"
                (= x ([] |u "|↘"))
                  , "|ù"
                (= x ([] "|ü" "|→"))
                  , "|ǖ"
                (= x ([] "|ü" "|↗"))
                  , "|ǘ"
                (= x ([] "|ü" "|↺"))
                  , "|ǚ"
                (= x ([] "|ü" "|↘"))
                  , "|ǜ"
                true $ str vowel tone
          :schema $ quote $ Fn String String (-> String) (:features :io)
        'markup-tone $ %{} 'CodeEntry
          :code $ quote $ defn markup-tone (x)
            let
                group-at $ fn (groups idx)
                  fn-type $ Fn
                    List $ Option String
                    , Number $ -> String
                  match (nth groups idx)
                    (:some opt)
                      match opt
                        (:some val) val
                        (:none) (raise |Missing-capture-group)
                    (:none) (raise |Missing-capture-group)
                replace-3 $ fn (text pattern)
                  fn-type $ Fn String String (-> String) (:features :io :js-ffi)
                  js-shared/regex-replace-with text (js-shared/regex-create pattern None)
                    fn (m)
                      let
                          gs $ :groups m
                          b $ group-at gs 0
                          b2 $ group-at gs 1
                          c $ group-at gs 2
                        str (mark-vowel b c) b2
                replace-2 $ fn (text pattern suffix)
                  fn-type $ Fn String String String (-> String) (:features :io :js-ffi)
                  js-shared/regex-replace-with text (js-shared/regex-create pattern None)
                    fn (m)
                      let
                          gs $ :groups m
                          b $ group-at gs 0
                          c $ group-at gs 1
                        str (mark-vowel b c) suffix
                x1 $ replace-3 x "|([aoeiuü])(ng?)([→↗↺↘])$"
                x2 $ replace-3 x1 "|([aoeiuü])([aoeiuü])([→↗↺↘])$"
                x3 $ replace-2 x2 "|([aoeiuü])r([→↗↺↘])$" |r
              replace-2 x3 "|([aoeiuü])([→↗↺↘])$" |
          :schema $ quote $ Fn String (-> String) (:features :io :js-ffi)
        'request-fullscreen! $ %{} 'CodeEntry
          :code $ quote $ defn request-fullscreen! ()
            browser/element-request-fullscreen! $ .unwrap $ browser/document-body
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi)
        'style-keystroke $ %{} 'CodeEntry
          :code $ quote $ def style-keystroke
            .merge ui/center $ {} (:width |60px) (:height |60px)
              :border $ str "|1px solid " $ hsl 0 0 90
              :margin |4px
              :cursor |pointer
              :user-select |none
              :font-size |20px
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require (respo-ui.core :as ui)
          respo-ui.core :refer $ hsl
          respo.core :refer $ defcomp defeffect <> >> div button textarea span input state-cursor pick-state
          respo.comp.space :refer $ =<
          reel.comp.reel :refer $ comp-typed-reel
          app.config :refer $ dev? initial-keyboard vowel-keyboard tone-keyboard
          app.schema :refer $ Op KeyboardInput
          js-ffi.browser :as browser
          js-ffi.shared :as js-shared
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'initial-keyboard $ %{} 'CodeEntry
          :code $ quote $ def initial-keyboard
            []
              [] |b |p |m |f |d |t |n |l
              [] |g |k |h |j |q |x |. |.
              [] |zh |ch |sh |r |z |c |s |.
              [] |y |w |. |. |. |. |. |.
          :schema $ quote $ List (List String)
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} $ :storage-key |proto-shuangpin
          :schema $ quote $ Map Tag String
        'tone-keyboard $ %{} 'CodeEntry
          :code $ quote $ def tone-keyboard
            [] $ [] |. |. "|→" "|↗" "|↺" "|↘" |. |.
          :schema $ quote $ List (List String)
        'vowel-keyboard $ %{} 'CodeEntry
          :code $ quote $ def vowel-keyboard
            []
              [] |a |o |e |i |u "|ü" |uan |ian
              [] |ai |ei |ui |ao |ou |iu |uo |uai
              [] |an |en |in |un "|ün" |ie "|üe" |er
              [] |ang |eng |ing |ong |iang |uang |iong |ua
          :schema $ quote $ List (List String)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel app.schema/store)
          :schema $ quote $ Ref (typed/State app.schema/Op app.schema/Store)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            dispatch-resolved! op
          :schema $ quote $ Fn app.schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-resolved! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-resolved! (op)
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (host/now-ms)
            render-app!
            , &unit
          :schema $ quote $ Fn app.schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            match
              storage-get $
                get config/site :storage-key
                , .unwrap
              (:some raw)
                match (try-parse-cirru-edn-as raw app.schema/Store)
                  (:ok store)
                    dispatch! $ app.schema/Op :hydrate-storage store
                  (:err _) &unit
              (:none) &unit
            render-app!
            listen-devtools! |k on-control!
            add-event-listener! |beforeunload $ fn (_) (persist-storage!)
            repeat! 60 persist-storage!
            println "|App started."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ def mount-target
            .unwrap $ dom/query-selector |.app
          :schema $ quote respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (dispatch-resolved! control)
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            storage-set!
              .unwrap $ get config/site :storage-key
              format-cirru-edn $ :store @*reel
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel app.schema/store
                render-app!
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  hud-ok! |ok~ |Ok
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit) (:features :io :js-ffi)
                hud-err! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'repeat! $ %{} 'CodeEntry
          :code $ quote $ defn repeat! (duration cb)
            set-interval! cb $ * 1000 duration
            , &unit
          :schema $ quote $ Fn Number
            Fn (-> Unit) (:features :state)
            -> Unit
            :features :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache!
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          reel.util :refer $ listen-devtools!
          reel.typed :as typed
          app.schema :as app.schema
          js-ffi.shared :as host
          respo.ffi.browser :as dom
          app.config :as config
          |./calcit.build-errors.mjs :default build-errors
          |bottom-tip :default hud!
          js-ffi.browser :refer $ add-event-listener! set-interval! storage-get storage-set!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'InputState $ %{} 'CodeEntry
          :code $ quote $ defstruct InputState
            :inputs $ List String
          :schema $ quote StructDef
        'KeyboardInput $ %{} 'CodeEntry
          :code $ quote $ defenum KeyboardInput
            :append $ List String
            :backspace
          :schema $ quote EnumDef
        'KeyboardState $ %{} 'CodeEntry
          :code $ quote $ defstruct KeyboardState
            :buffer $ List String
          :schema $ quote StructDef
        'LocalState $ %{} 'CodeEntry
          :code $ quote $ defunion LocalState InputState KeyboardState
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op (:hydrate-storage app.schema/Store)
            :edit-state (List respo.schema/CoordKey) app.schema/LocalState
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp Op reel.typed/Control
          :schema $ quote UnionDef
        'StateValue $ %{} 'CodeEntry
          :code $ quote $ defunion StateValue (List respo.schema/CoordKey) (Map respo.schema/CoordKey StateValue)
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey StateValue
          :schema $ quote StructDef
        'decode-store $ %{} 'CodeEntry
          :code $ quote $ defn decode-store (raw) (decode-map-as raw Store)
          :schema $ quote $ Fn EdnValue (-> Store)
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states $ {} $ :cursor ([])
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'update-state-map $ %{} 'CodeEntry
          :code $ quote $ defn update-state-map (states cursor new-data)
            match (.first cursor)
              (:none) (.assoc states :data new-data)
              (:some key)
                let
                    child $ match (.get states key)
                      (:some existing)
                        match existing
                          (Map m) m
                          _ $ {}
                      (:none) ({})
                  .assoc states key $ update-state-map child (.rest cursor) new-data
          :schema $ quote $ Fn (Map respo.schema/CoordKey app.schema/StateValue) (List respo.schema/CoordKey) app.schema/StateValue
            -> $ Map respo.schema/CoordKey app.schema/StateValue
        'updater $ %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:hydrate-storage data) data
              (:edit-state cursor data)
                assoc store :states $ update-state-map (:states store) cursor $ match data
                  (app.schema/InputState input)
                    {} $ :inputs $ :inputs input
                  (app.schema/KeyboardState keyboard)
                    {} $ :buffer $ :buffer keyboard
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater
