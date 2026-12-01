// Si el NPC refleja que otro jugador tiene inmunidad activa, aturde al chocar
if (other.has_immunity_active) {
    show_debug_message("Aturdido");
	activate_stun()
}