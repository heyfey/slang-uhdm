function automatic logic f(); return 1'b1; endfunction
module sub (input logic x);
endmodule
module top #(parameter P = 1) (input logic a, output logic o);
  wire w;
  sub u [2] (.x(f()));
endmodule
