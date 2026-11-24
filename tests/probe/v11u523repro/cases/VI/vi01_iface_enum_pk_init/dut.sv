typedef enum logic [1:0] { E0, E1, E2 } e_t;
interface st_if;
  e_t [3:0] x = {E1, E2, E0, E1};
endinterface
module top(output logic [7:0] o);
  st_if f();
  assign o = f.x;
endmodule
