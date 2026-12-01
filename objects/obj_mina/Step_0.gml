if (explotada) exit;

// 1. Explota si se acaba su tiempo
if (current_time >= expirar_en) {
    detonar();
    exit;
}