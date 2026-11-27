// v11u550 F/fa05_ansi_call
module gate(output integer w = bar(4));
  function automatic integer bar(integer a);
    bar = 2 ** a;
  endfunction
endmodule
