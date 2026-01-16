#include <sourcemod>
#include <sdktools>

public void OnPluginStart()
{
    // Registra un comando que puede ser utilizado para manejar la situación
    // con el fin de suprimir mensajes no deseados.
    HookEvent("player_connect", OnPlayerConnect, EventHookMode_Post);
}

public void OnPlayerConnect(Event event, const char[] name, bool firstTime)
{
    // Este hook se dispara cuando un jugador se conecta al servidor
    // Verificamos si la información del jugador es válida.

    int client = GetClientOfUserId(GetEventInt(event, "userid"));

    // Si no se encuentra un cliente asociado con este userid, ignoramos el error.
    if (client == 0)
    {
        // El usuario no está en el juego o el id es inválido, se maneja sin error.
        //PrintToServer("Aviso: 'userid not found' ignorado para el jugador con userid %d.", GetEventInt(event, "userid"));
        return;
    }

    // Si el usuario está conectado correctamente, continuamos con el flujo normal
    //PrintToServer("Jugador %s conectado con un userid válido: %d.", name, GetEventInt(event, "userid"));
}
