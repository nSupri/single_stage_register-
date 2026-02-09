module reg_block #(
    parameter int WIDTH = 32
)
(
    input  logic clk,
    input  logic rst_n,
    int_face.inwards in_intf,
    int_face.outwards out_intf
);

    logic [WIDTH-1:0] data_reg;
    logic             valid_reg;

    assign out_intf.data  = data_reg;
    assign out_intf.valid = valid_reg;

    assign in_intf.ready = ~valid_reg || out_intf.ready;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_reg <= 1'b0;
        end
        else begin
            if (in_intf.valid && in_intf.ready) begin
                data_reg  <= in_intf.data;
                valid_reg <= 1'b1;
            end
            // Output handshake (no new input)
            else if (out_intf.valid && out_intf.ready) begin
                valid_reg <= 1'b0;
            end
        end
    end

endmodule:reg_block
