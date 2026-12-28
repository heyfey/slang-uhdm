module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y, input logic s);
  function automatic logic [7:0] f(input logic [7:0] v); return v; endfunction
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.b(f(x)));
  end
endmodule
