module leaf;
  int x;
  initial begin
    fork : n
    join_any : n
    x = 1;
  end
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u ();
    initial begin
      fork : m
      join_none : m
      fork
      join_any
    end
  end
  if (1) begin : h
    leaf v ();
  end
endmodule
