shader_type canvas_item;

uniform float cycle_duration : hint_range(1.0, 60.0) = 12.0;

uniform float appear_start : hint_range(0.0, 1.0) = 0.15;// quando começa a aparecer (0-1 do ciclo)

uniform float appear_end : hint_range(0.0, 1.0) = 0.45;  // quando some

uniform float reveal_speed : hint_range(0.5, 5.0) = 1.2; // velocidade do "wipe" vertical

uniform float walk_amount : hint_range(-0.5, 0.5) = 0.12;// deslocamento vertical da textura

uniform float glow : hint_range(0.0, 4.0) = 1.4;// intensidade da luz

void fragment() {
	
    float cycle_t = mod(TIME, cycle_duration) / cycle_duration;

    vec4 final_color = vec4(0.0, 0.0, 0.0, 0.0); // preto/invisível por padrão

    if (cycle_t >= appear_start && cycle_t <= appear_end) {
		
        float local_t = (cycle_t - appear_start) / (appear_end - appear_start);

//	 	Revelação de baixo para cima
		
// 		UV.y = 0 é o topo da imagem, UV.y = 1 é a base
		
        float reveal = clamp(local_t * reveal_speed, 0.0, 1.0);

// Inverte a lógica: começa revelando a base (UV.y próximo de 1)
		
        bool is_revealed = UV.y > (1.0 - reveal);

// Simula movimento vertical (entidade passando/andando)
		
        vec2 moving_uv = UV + vec2(0.0, local_t * walk_amount);

        vec4 sampled = texture(TEXTURE, moving_uv);

        if (is_revealed) {
			
            vec3 lit = sampled.rgb * glow;
			
            final_color = vec4(lit, sampled.a);
        }
    }

    COLOR = final_color;
}