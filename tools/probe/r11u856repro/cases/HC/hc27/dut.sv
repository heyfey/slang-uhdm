module sub;
  function void t(input integer a);
    $display("t %0d", a);
  endfunction
endmodule

module top;
  sub u();
  sub v();
  initial begin
    t(1);
    v.t(2);
  end
  function void t(input integer a);
    $display("top t %0d", a);
  endfunction
endmodule
