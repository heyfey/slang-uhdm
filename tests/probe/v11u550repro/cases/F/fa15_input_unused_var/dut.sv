// v11u550 F/fa15_input_unused_var
module gate(w, i);
  function automatic integer bar(integer a);
    bar = a - 1;
  endfunction
  input logic i;
  output integer w = bar(10);
  integer v = bar(7);
endmodule
