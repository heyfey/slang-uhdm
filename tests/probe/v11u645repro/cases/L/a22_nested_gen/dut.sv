module top(output logic [3:0] o);
  let A = 1;
  if (1) begin : g
    if (1) begin : h
      assign o = A;
    end
  end
endmodule
