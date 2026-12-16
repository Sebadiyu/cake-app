# ✅ Para terminar cuando vuelvas — Tortas Claudia

Todo el código ya está hecho. Solo falta **cargar esto en Supabase y Netlify**. Son 3 pasos.

---

## 1) Base de datos + fotos (Supabase) — una sola vez

1. Entrá a tu proyecto en **supabase.com** → menú izquierdo **SQL Editor** → **New query**.
2. Abrí el archivo **`supabase/00-setup-completo.sql`**, copiá **todo** y pegalo.
3. Tocá **Run**. Tiene que decir **Success**.

Eso crea de una: `pedidos`, `insumos`, `recetas`, `movimientos`, `vitrina` y el **bucket de fotos**. Es seguro aunque algunas tablas ya existan.

> ⚠️ Si la última parte (storage/policies) diera error, no pasa nada: andá a **Storage → New bucket**, nombre `vitrina`, marcá **Public**, y creá. Con eso alcanza para las fotos.

---

## 2) Subir la app actualizada (Netlify)

1. **app.netlify.com** → tu sitio **cake-app-claudia** → pestaña **Deploys**.
2. Arrastrá la carpeta **`Tortas Claudia`** completa a la zona de deploy.
3. Listo: queda la última versión en `cake-app-claudia.netlify.app`.

> El service worker ya está arreglado para traer **siempre la última versión**, así que no vas a ver páginas viejas.

---

## 3) Probar

- En el panel, entrá a **Vitrina** → **+ Torta**, subí una foto, poné nombre y precio, dejala **Visible**.
- Abrí **Ver / compartir** (o directamente `cake-app-claudia.netlify.app/landing.html`): tiene que aparecer la torta.
- Ese link de la **landing** es el que compartís por Instagram/WhatsApp. 🎂

---

## Estado de las secciones

| Sección | Estado |
|---|---|
| 🧮 Calculadora de costos | ✅ Lista y probada |
| 💵 Gastos e ingresos | ✅ Lista (falta correr el SQL del paso 1) |
| 📋 Pedidos | ✅ Lista y probada |
| 🎂 Vitrina + Landing pública | ✅ Lista (falta paso 1 y 2) |

## Opcional (para después)
- **Keep-alive** de Supabase (que no se pause por inactividad): lo más robusto es conectar el proyecto a **GitHub**, que además te daría deploy automático. Lo vemos cuando quieras.
