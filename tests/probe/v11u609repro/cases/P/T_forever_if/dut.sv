module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  logic [7:0] mem [0:7];
  task automatic g(input logic [2:0] a);
    q = a;
  endtask
  function automatic logic [2:0] h(input logic [2:0] a);
    return a;
  endfunction
  function automatic void vf(input logic [2:0] a);
    q = a;
  endfunction
  logic [2:0] oo;
  task automatic t(input logic [7:0] v, output logic [2:0] r);
    logic [2:0] e;
    r = 3'b0;
    begin
      e[0] = v[1];
      fork if (e != 3'b0) r = 3'b1; join
    end
  endtask
  initial t(d, oo);
  assign o = oo;
endmodule
