module top(output logic [3:0] o);
  always_comb begin
    let A = 1;
    o = A;
  end
endmodule
