parameter int foo = 32'H7fFF;
module top(output logic signed [31:0] o);
  if (1) begin : g
    assign o = foo;
  end
endmodule
