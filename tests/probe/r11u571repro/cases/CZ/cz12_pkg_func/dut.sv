// pass 571 CZ: a package function, called from a module.
package p;
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'bzzzzzzz0: return 4'd0;
      8'b00011111: return 4'd5;
      default:     return 4'd9;
    endcase
  endfunction
endpackage
module dut(output logic [3:0] o);
  assign o = p::f(8'b00011111);
endmodule
