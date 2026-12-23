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
  function automatic logic [2:0] f(input logic [2:0] e);
    logic [2:0] r;
    r = 3'b0;
    e[0] = 1'b1;
    do r = r + 1; while (e != r);
    return r;
  endfunction
  assign o = f(d[2:0]);
endmodule
