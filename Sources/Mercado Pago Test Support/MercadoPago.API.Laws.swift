public import Mercado_Pago

extension MercadoPago.API {
    public enum Laws {}
}

extension MercadoPago.API.Laws {
    public static func reads(_ call: MercadoPago.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: MercadoPago.API.router)
    }
}
