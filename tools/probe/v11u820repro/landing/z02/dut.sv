package fp;
  function automatic int unsigned width(int unsigned n);
    return (n <= 1) ? 1 : $clog2(n);
  endfunction
  function automatic int sel3(int k);
    return (k == 0) ? 10 : (k == 1) ? 20 : 30;
  endfunction
endpackage
package gp;
  parameter int unsigned Depth = 12;
  parameter int unsigned AW = fp::width(Depth);
  parameter logic [7:0] B8 = fp::width(1);
  parameter U = fp::width(Depth);
  parameter int S = fp::sel3(1);
endpackage
interface bus_if #(parameter int unsigned D = gp::Depth);
  import fp::*;
  localparam int unsigned A = width(D);
  logic [A-1:0] addr;
  function automatic int mode(int m);
    return (m == 2) ? 5 : 6;
  endfunction
  int md;
  assign md = mode(2) + sel3(0);
endinterface
module y02 (output logic [gp::AW-1:0] q, output int r);
  bus_if b0 ();
  bus_if #(1) b1 ();
  assign q = gp::AW'(fp::width(1));
  assign r = fp::sel3(2) + gp::S + b0.md + int'(gp::B8) + gp::U;
endmodule
