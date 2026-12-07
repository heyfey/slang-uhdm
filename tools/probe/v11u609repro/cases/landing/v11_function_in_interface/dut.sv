interface calc_if (input logic [7:0] d);
  logic [2:0] res;
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    e = 3'b0;
    e[0] = v[1];
    r = 3'b0;
    if (e != 3'b0) r = 3'b1;
    return r;
  endfunction
  assign res = f(d);
endinterface
module dut (input logic [7:0] d, output logic [2:0] o);
  calc_if c (.d(d));
  assign o = c.res;
endmodule
