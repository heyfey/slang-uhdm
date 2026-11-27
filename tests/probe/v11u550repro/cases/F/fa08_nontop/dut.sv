// v11u550 F/fa08_nontop
module sub(w);
  function automatic integer bar(integer a);
    bar = 2 ** a;
  endfunction
  output integer w = bar(3);
endmodule
module gate(output integer y);
  sub u(.w(y));
endmodule
