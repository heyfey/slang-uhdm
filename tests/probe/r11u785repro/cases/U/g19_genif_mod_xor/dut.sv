// pass 785 grid U: a generate-if around a module instance whose arm folds
module sub #(parameter int P = 0) (output logic [31:0] o);
  assign o = (P == 0) ? (32'd6 ^ 32'd3) : 32'd1;
endmodule
module top #(parameter bit EN = 1) (output logic [31:0] o);
  if (EN) begin : gb
    sub #(.P(0)) u (.o(o));
  end
endmodule
