module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  function automatic T [1:0] f(input T [1:0] a);
    T [1:0] v;
    v = a;
    return v;
  endfunction
  assign q = f(d);
endmodule
