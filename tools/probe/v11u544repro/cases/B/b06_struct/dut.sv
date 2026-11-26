module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 1) (output logic [7:0] o);
  typedef struct packed {logic [3:0] a, b;} st_t;
  leaf u (.i(st_t'(P)), .o(o));
endmodule
