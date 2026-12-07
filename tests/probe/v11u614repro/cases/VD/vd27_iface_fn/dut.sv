typedef int i_t;
interface ifc;
  function void g(i_t k = 3); endfunction
endinterface
module top; ifc i(); endmodule
