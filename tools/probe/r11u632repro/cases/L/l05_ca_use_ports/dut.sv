module top(output logic [3:0] o);
  let F(x) = x + 1;
  assign o = F(2);
endmodule
