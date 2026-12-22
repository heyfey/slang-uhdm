// pass 785 grid U: a module-scope ternary arm, the module instantiated in a generate-for
module sub #(parameter int P = 0) (output logic [31:0] o);
  assign o = (P == 0) ? $clog2(33) : '0;
endmodule
module top (output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : gb
    sub #(.P(i)) u (.o(o[i]));
  end
endmodule
