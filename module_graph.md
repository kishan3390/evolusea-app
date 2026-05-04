```mermaid
graph TD
    subgraph App
        app[app]
    end
    subgraph Features
        f_profile[f_profile]
        f_forced_update[f_forced_update]
        f_component_catalog[f_component_catalog]
        f_legal[f_legal]
        f_authentication[f_authentication]
        f_notifications[f_notifications]
    end
    subgraph Data
        d_user[d_user]
        d_firebase_analytics[d_firebase_analytics]
        d_in_app_notifications[d_in_app_notifications]
        d_firebase_notifications[d_firebase_notifications]
        d_firebase_authentication[d_firebase_authentication]
    end
    subgraph Core
        core[core]
        design_system[design_system]
    end
    f_profile --> core
    f_profile --> design_system
    f_profile --> d_user
    f_profile --> d_firebase_authentication
    f_forced_update --> core
    f_forced_update --> design_system
    d_user --> core
    app --> core
    app --> design_system
    app --> d_user
    app --> d_firebase_authentication
    app --> d_firebase_analytics
    app --> d_firebase_notifications
    app --> d_in_app_notifications
    app --> f_authentication
    app --> f_forced_update
    app --> f_notifications
    app --> f_profile
    app --> f_legal
    design_system --> core
    d_firebase_analytics --> core
    d_in_app_notifications --> core
    f_legal --> core
    f_legal --> design_system
    f_authentication --> core
    f_authentication --> design_system
    f_authentication --> d_firebase_authentication
    f_authentication --> d_user
    d_firebase_notifications --> core
    d_firebase_authentication --> core
    f_notifications --> core
    f_notifications --> design_system
    f_notifications --> d_firebase_notifications
    f_notifications --> d_in_app_notifications
    classDef default fill:#f9f9f9,stroke:#333,stroke-width:2px,color:#000;
    classDef app fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px,color:#4a148c;
    classDef feature fill:#e8f5e9,stroke:#2e7d32,stroke-width:2px,color:#1b5e20;
    classDef domain fill:#fff3e0,stroke:#e65100,stroke-width:2px,color:#bf360c;
    classDef core fill:#e1f5fe,stroke:#0288d1,stroke-width:2px,color:#01579b;
    class app app;
    class f_profile feature;
    class f_forced_update feature;
    class f_component_catalog feature;
    class f_legal feature;
    class f_authentication feature;
    class f_notifications feature;
    class d_user domain;
    class d_firebase_analytics domain;
    class d_in_app_notifications domain;
    class d_firebase_notifications domain;
    class d_firebase_authentication domain;
    class core core;
    class design_system core;
```
