module top(output logic [3:0] o);
  let A = 1;
  let F(x) = x + A;
  assign o = F(2);
endmodule
