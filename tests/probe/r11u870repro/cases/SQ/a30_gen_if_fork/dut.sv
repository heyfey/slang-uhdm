module top #(parameter P = 1);
  int x, y, z;
  if (P == 1) begin : g
    initial fork
      z = 'h0;
      randsequence(main) main : { x = 1; }; endsequence
      y = 2;
    join
  end
endmodule
