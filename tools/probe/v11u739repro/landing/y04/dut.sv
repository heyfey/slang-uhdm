package p;
  parameter int AW = 16;
  function automatic int width();
    return 8;
  endfunction
  typedef logic [63:0] data_t;
  typedef bit [AW-1:0] addr_t;
  typedef logic [width()-1:0] fn_t;
  typedef logic [$clog2(AW)-1:0] clog_t;
  typedef data_t [1:0] pair_t;
  typedef struct packed { data_t d; addr_t a; } rec_t;
  class holder;
    data_t arr [3];
    fn_t f0;
    clog_t g0;
    pair_t pr;
    rec_t rc;
    function data_t sum();
      data_t acc;
      acc = 64'd0;
      foreach (arr[i]) acc = acc + arr[i];
      for (int k = 0; k < 3; k++) begin
        data_t step;
        step = arr[k];
        acc = acc ^ step;
      end
      return acc;
    endfunction
  endclass
endpackage
interface ifc;
  p::data_t bus;
  p::addr_t adr;
endinterface
module leaf (input p::data_t di, input p::addr_t ai, output p::data_t dq);
  p::data_t n0;
  p::data_t n1, n2;
  p::addr_t w0;
  wire p::data_t w1;
  assign w1 = di;
  assign w0 = ai;
  assign n0 = di;
  assign n1 = n0;
  assign n2 = n1 + w0;
  assign dq = n2;
endmodule
module dut import p::*; (input data_t di, input addr_t ai, output data_t dq [3], output data_t s);
  ifc u_if ();
  holder h;
  for (genvar g = 0; g < 2; g++) begin : gen
    data_t gv;
    addr_t ga;
    assign ga = ai + g;
    assign gv = di + ga;
    leaf l (.di(gv), .ai(ga), .dq(dq[g]));
  end
  if (AW == 16) begin : gif
    data_t iv;
    assign iv = di;
    assign dq[2] = iv;
  end
  assign u_if.bus = di;
  assign u_if.adr = ai;
  initial begin
    h = new();
    s = h.sum();
  end
endmodule
