package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top(input logic s, output logic [2:0] a);
  ifc i();
  function automatic logic [2:0] get(input logic k);
    return i.arr[k].a;
  endfunction
  always_comb a = get(s);
endmodule
