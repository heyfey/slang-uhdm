module top(output logic [3:0] o);
  if (1) begin : g
    let A = 1;
    assign o = A;
  end
endmodule
