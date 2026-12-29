module leaf;
endmodule

module sub;
  function void t(input integer a);
    $display("t %0d", a);
  endfunction
endmodule

module top;
  leaf l();
  sub u();
  initial u.t(1);
endmodule
