module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3) (output logic [7:0] o);
  typedef struct packed {logic [3:0] a, b;} st_t;
  sub2 #(.T(st_t)) s (.o(o));
endmodule
module sub2 #(parameter type T = logic [7:0]) (output logic [7:0] o);
  leaf u (.i(T'(3 + 1)), .o(o));
endmodule
