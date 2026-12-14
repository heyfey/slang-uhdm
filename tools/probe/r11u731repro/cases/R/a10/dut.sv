module child #(parameter type it_t = logic) (output logic [3:0] o);
  it_t v;
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  localparam type T = struct packed { logic [3:0] a; logic [3:0] b; };
  child #(.it_t(T)) dut (.o(o));
endmodule
