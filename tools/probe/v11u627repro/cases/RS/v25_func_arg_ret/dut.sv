typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  function automatic PT [1:0] f(input PT [1:0] a);
    return a;
  endfunction
  PT [1:0] bus;
  assign bus = f('0);
  assign y = bus[0].pay;
endmodule
