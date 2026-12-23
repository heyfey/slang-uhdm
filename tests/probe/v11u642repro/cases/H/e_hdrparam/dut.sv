module dut #(parameter type q_t = struct packed { logic [63:0] x; logic [63:0] y; }, parameter q_t P = '{x: 64'('1), y: 64'(2)}) (input logic s, output logic [63:0] o);
  assign o = s ? P.x : P.y;
endmodule
