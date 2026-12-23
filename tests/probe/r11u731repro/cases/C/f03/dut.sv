module child #(parameter type it_t = logic) (output logic [3:0] o);
  assign o = '0;
endmodule
module mid #(parameter type T = struct packed { logic [3:0] a; logic [3:0] b; }) (output logic [3:0] o);
  child #(.it_t(T)) dut (.o(o));
endmodule
module top(output logic [3:0] o);
  mid m (.o(o));
endmodule
