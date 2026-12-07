--[[
    ███╗   ██╗ ██████╗ ██╗   ██╗███████╗██████╗  █████╗     ███████╗████████╗ ██████╗ ██████╗ ███████╗
    ████╗  ██║██╔═══██╗██║   ██║██╔════╝██╔══██╗██╔══██╗    ██╔════╝╚══██╔══╝██╔═══██╗██╔══██╗██╔════╝
    ██╔██╗ ██║██║   ██║██║   ██║█████╗  ██████╔╝███████║    ███████╗   ██║   ██║   ██║██████╔╝█████╗
    ██║╚██╗██║██║   ██║╚██╗ ██╔╝██╔══╝  ██╔══██╗██╔══██║    ╚════██║   ██║   ██║   ██║██╔══██╗██╔══╝
    ██║ ╚████║╚██████╔╝ ╚████╔╝ ███████╗██║  ██║██║  ██║    ███████║   ██║   ╚██████╔╝██║  ██║███████╗
    ╚═╝  ╚═══╝ ╚═════╝   ╚═══╝  ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝    ╚══════╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝╚══════╝

                                https://discord.gg/GpSUkeyrZa
]]

Config = {}

-- INTERFAZ
Config.UI = {
    BrandPrimary = "NOVERA",
    BrandSecondary = "STORE",

    AccentColor = "#24d477",
    AccentDarkColor = "#159657",

    CreateTag = "CREACIÓN DE PERSONAJE",
    EditTag = "EDICIÓN DE PERSONAJE",
    CreateTitle = "IDENTIDAD",
    EditTitle = "MODIFICAR IDENTIDAD",
    CreateDescription = "Crea la identidad oficial de tu personaje.",
    EditDescription = "Actualiza únicamente los datos que quieras cambiar.",

    IdentityTitle = "Identidad",
    IdentityDescription = "Nombre y datos principales.",
    FirstNameLabel = "Nombre",
    FirstNamePlaceholder = "Nombre",
    LastNameLabel = "Apellido",
    LastNamePlaceholder = "Apellido",
    HeightLabel = "Altura del personaje",
    HeightPlaceholder = "180",

    GenderTitle = "Género",
    GenderDescription = "Selecciona el género del personaje.",
    MaleText = "Hombre",
    FemaleText = "Mujer",

    NamePreviewLabel = "NOMBRE EN EL SERVIDOR",
    NamePreviewDescription = "Este será tu nombre oficial.",
    CharacterPreviewText = "VISTA PREVIA DEL PERSONAJE",
    CurrentCharacterText = "PERSONAJE ACTUAL",

    BirthTitle = "Fecha de nacimiento",
    BirthDescription = "Selecciona la fecha del personaje.",
    YearLabel = "Seleccionar año",
    MonthLabel = "Seleccionar mes",
    DayLabel = "Seleccionar día",
    SelectedDateLabel = "FECHA SELECCIONADA",

    CreateButton = "CREAR IDENTIDAD",
    EditButton = "GUARDAR CAMBIOS",
    ButtonSubtext = "Guardar y continuar al servidor",
}

-- VALIDACIONES
Config.Identity = {
    NameMinLength = 2,
    NameMaxLength = 16,
    MinimumAge = 16,
    MaximumAge = 90,
    MinimumHeight = 140,
    MaximumHeight = 220,

    DefaultBirthYear = 2000,
    DefaultBirthMonth = 1,
    DefaultBirthDay = 1,
}

-- MARKER DE EDICIÓN
Config.EditMarker = {
    Enabled = true,
    Position = { x = 1792.906, y = -1566.346, z = 13.106 },
    Type = "cylinder",
    Size = 1.5,
    Color = { r = 36, g = 212, b = 119, a = 150 },
    BlockWhileInVehicle = true,
}

-- SISTEMA
Config.Database = {
    File = "register.db",
}

Config.Timing = {
    LoginCheckDelay = 1200,
    ResourceStartCheckDelay = 1000,
    ResolutionCheckInterval = 500,
}
