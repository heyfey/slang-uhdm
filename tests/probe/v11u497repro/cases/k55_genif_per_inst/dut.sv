module sub #(parameter bit EN = 0) (input int a, output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  if (EN) begin : G
    assign y = f(a);
  end
  else begin : H
    assign y = 0;
  end
endmodule
module dut(input int a, output int y1, output int y2);
  sub #(.EN(1)) u1(.a(a), .y(y1));
  sub #(.EN(0)) u2(.a(a), .y(y2));
endmodule
