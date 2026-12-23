// § lhsIfaceElemHpSpan551: an interface-array element member written in a function and a task
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  task automatic tk(input logic [3:0] x);
    f[1].v = x;
  endtask
  function automatic void fn(input logic [3:0] x);
    f[0].v = x;
  endfunction
  always_comb begin
    fn(a);
    tk(a);
  end
  assign o = f[0].v ^ f[1].v;
endmodule
