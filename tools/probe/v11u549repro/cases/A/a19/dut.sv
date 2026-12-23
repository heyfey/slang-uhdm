// a case inside a function in an interface, used by a cont assign in the interface
interface ifc(input logic [1:0] s);
  logic [7:0] y;
  function automatic logic [7:0] f(input logic [1:0] k);
    logic [7:0] b;
    case (k)
      2'd0: b = '1;
      default: b = '0;
    endcase
    return b;
  endfunction
  assign y = f(s);
endinterface
module dut(input logic [1:0] s, output logic [7:0] y);
  ifc u(s);
  assign y = u.y;
endmodule
