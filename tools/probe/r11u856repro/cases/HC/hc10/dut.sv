module sub;
  function void t(input integer a);
    $display("t %0d", a);
  endfunction
endmodule

module top;
  sub u();
  function void w;
    u.t(1);
  endfunction
  initial w();
endmodule
