module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  typedef struct packed { PT f; } w_t;
  w_t w;
  PT [1:0] arr;
  assign w = '0;
  assign arr = '0;
  assign y = arr[1].pay ^ w.f.pay;
endmodule
