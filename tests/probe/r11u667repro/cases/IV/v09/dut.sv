package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top(input logic s, output logic [2:0] a);
  ifc i();
  always_comb begin
    case (s)
      1'b0: a = i.arr[s].a;
      default: a = 3'd1;
    endcase
  end
endmodule
