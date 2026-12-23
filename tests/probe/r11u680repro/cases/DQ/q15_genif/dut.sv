module top #(parameter bit E = 1) (output logic [31:0] o);
  if (E) begin : g
    logic [31:0] m [0:3];
    assign m = '{default: 32'h5};
    assign o = m[0];
  end
endmodule
