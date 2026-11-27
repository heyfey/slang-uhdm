// v11u550 F/fa10_call_plus
module gate(w);
  function automatic integer bar(integer a);
    bar = 2 ** a;
  endfunction
  output integer w = bar(4) + 1;
endmodule
