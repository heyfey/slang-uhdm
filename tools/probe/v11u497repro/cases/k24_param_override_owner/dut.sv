module sub #(parameter int P = 1) (output int y);
  function automatic int f(int x);
    int a;
    byte b;
    if (x > 2) begin
      a = 7;
      return a;
    end
    else begin
      b = 8;
      return b;
    end
  endfunction
  assign y = f(P);
endmodule
module dut(output int y1, output int y2);
  sub #(.P(5)) u1(.y(y1));
  sub #(.P(0)) u2(.y(y2));
endmodule
