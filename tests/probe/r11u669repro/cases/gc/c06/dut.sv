// struct and enum in generate if
typedef enum logic [1:0] {A, B, C} e_t;
typedef struct packed { logic [1:0] f; e_t e; } s_t;
module top(input logic [3:0] a, output logic [3:0] y);
  if (1) begin : g
    s_t s;
    assign s = a;
    assign y = {s.e, s.f};
  end
endmodule
