module top #(
  parameter bit ICache = 1'b0,
  parameter bit ICacheScramble = 1'b0
) (input logic [1:0] tr, input logic tw, input logic [7:0] ta, input logic [3:0] td, output logic o);
  localparam int unsigned NumAddrScrRounds = ICacheScramble ? 2 : 0;
  logic [1:0] ic_tag_req;
  logic ic_tag_write;
  logic [7:0] ic_tag_addr;
  logic [3:0] ic_tag_wdata;
  assign ic_tag_req = tr;
  assign ic_tag_write = tw;
  assign ic_tag_addr = ta;
  assign ic_tag_wdata = td;
  if (ICache) begin : gen_rams
    assign o = 1'b0;
  end else begin : gen_norams
    logic unused_ram_inputs;
    assign unused_ram_inputs = (|ic_tag_req) & ic_tag_write & (|ic_tag_addr) &
                               (|ic_tag_wdata) & (|NumAddrScrRounds);
    assign o = unused_ram_inputs;
  end
endmodule
