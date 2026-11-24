typedef struct packed { logic [1:0] a; logic b; } s3_t;
class C;
  s3_t [1:0] arr [2];
  function void put(s3_t v); arr[0][0] = v; endfunction
endclass
module top(input logic [2:0] d, output logic [2:0] o);
  s3_t [1:0] r [2];
  assign r[0][0] = d;
  assign r[0][1] = '0;
  assign r[1] = r[0];
  assign o = r[1][0];
endmodule
