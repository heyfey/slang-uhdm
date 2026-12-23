interface ifc();
  function integer g(input integer x); int t; t = x * 7; g = t; endfunction
  localparam P = g(3);
endinterface
module top(); ifc i(); endmodule
